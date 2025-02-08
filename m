From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Sat, 08 Feb 2025 23:05:52 +0000
Message-ID: <363336.c2645976047@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2645976047
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: That was it. The service works just fine after deleting ```onedrive*.service``` from ```~/.config/systemd/user/```. Maybe this could be a build step for this package. Or maybe a build step could be to disable the service if it is enabled during build in order to avoid a dangling service like this.  Thoughts?
