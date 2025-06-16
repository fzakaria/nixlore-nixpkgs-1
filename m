From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Mon, 16 Jun 2025 23:20:20 +0000
Message-ID: <403094.c2978454794@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094#issuecomment-2978454794
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Another attempt at this. Ive opted to remove all the bits where to git info is expected. This changes the output of the `oxide version` command slightly since theres no commit info. I've also bumped the pkg to the latest version (0.12.0+20250604.0.0) that was released last week.

@djacu
