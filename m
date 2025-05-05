From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 13:06:39 +0000
Message-ID: <403862.r2814727743@nixpkgs.nixlore.dev>
In-Reply-To: <403862@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#pullrequestreview-2814727743
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I took a look at the build system of this project and found that the static library is not needed to run the tests. I've submitted https://github.com/Stiffstream/sobjectizer/pull/95, which you can make use of with `fetchpatch`.
