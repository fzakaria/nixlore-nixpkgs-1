From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Sat, 16 Mar 2024 00:15:03 +0000
Message-ID: <295650.c2000743366@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-2000743366
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to recover my work on updating system_cmds to 970.0.4. I’m going to open an update PR this weekend once I confirm the stdenv bootstrap builds for both Darwin platforms. I was hoping to wait until after the newer SDKs were added, but it would be better to land it now instead of adding workarounds that are fixed with an update.
