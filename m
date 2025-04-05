From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: 0.80.0 -> 0.81.0, enable update script
Date: Sat, 05 Apr 2025 19:07:44 +0000
Message-ID: <395978.c2781046779@nixpkgs.nixlore.dev>
In-Reply-To: <395978@nixpkgs.nixlore.dev>
References: <395978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395978#issuecomment-2781046779
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey i just realized we have to add an extra args to the update script to only pick up real releases not the dev ones. Just in case you have time for it.
