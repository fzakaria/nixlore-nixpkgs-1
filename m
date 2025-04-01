From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.swh-storage: init at 3.1.0
Date: Tue, 01 Apr 2025 16:19:28 +0000
Message-ID: <394954.c2769906713@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954#issuecomment-2769906713
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmrauh Is it OK for you if I remove `wsnsimpy` ? It is broken with modern version of python, and unmaintained :(

I have opened another PR to make the review process easier: https://github.com/NixOS/nixpkgs/pull/395221
