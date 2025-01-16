From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Thu, 16 Jan 2025 16:52:36 +0000
Message-ID: <361006.c2596231512@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2596231512
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrix I can confirm that increasing `fs.inotify.max_user_watches` and `fs.inotify.max_user_instances` now makes the build pass on the machine it consistently failed before.
