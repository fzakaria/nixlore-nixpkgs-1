From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jitsi-meet: Update list of enabled Prosody modules
Date: Wed, 01 Nov 2023 01:00:14 +0000
Message-ID: <264400.c1788239447@nixpkgs.nixlore.dev>
In-Reply-To: <264400@nixpkgs.nixlore.dev>
References: <264400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264400#issuecomment-1788239447
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is good now, I still have local changes for enabling the whiteboard and Secure Domain authentication with Prosody internal credentials, but I’ll save those for subsequent PRs since those are both optional extra components and at least the whiteboard requires the metadata module enabled here.
