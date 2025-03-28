From: "nyukuru" <nyukuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dunst: init module
Date: Fri, 28 Mar 2025 07:01:31 +0000
Message-ID: <387511.c2760392538@nixpkgs.nixlore.dev>
In-Reply-To: <387511@nixpkgs.nixlore.dev>
References: <387511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387511#issuecomment-2760392538
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the example and release note entry now

Also I wanted to clear up from earlier, you don't need to restart the system to apply changes to the config. You just need to restart the dunst user service. Rebooting, of course, is just one way that the service will get restarted. I do wish there was some way this could be communicated easier to the user but, oh well.
