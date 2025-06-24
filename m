From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/chrony: add systemd service notify support
Date: Tue, 24 Jun 2025 11:22:42 +0000
Message-ID: <416715.c2999942105@nixpkgs.nixlore.dev>
In-Reply-To: <416715@nixpkgs.nixlore.dev>
References: <416715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416715#issuecomment-2999942105
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I deleted the comment.

 My chrony config prevented initstepslew from working properly which prevented chronyd from sending the ready notification. In simple mode, the service itself would still run and set the time even though initstepslew failed. So it made it seem like notify was the problem.

Fixing my chronyd config fixed initstepslew, fixed the systemd-notify.
