From: "petertrotman" <petertrotman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diagon: init at 1.1.158
Date: Sun, 16 Nov 2025 13:24:59 +0000
Message-ID: <297736.c3538753034@nixpkgs.nixlore.dev>
In-Reply-To: <297736@nixpkgs.nixlore.dev>
References: <297736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297736#issuecomment-3538753034
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir good catch, it was needed with a previous commit but I guess they removed their submodules in a version bump. I've updated the versions and removed the deepClone. Hopefully it will work now.
