From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-container-registry-4.17.1: fails tests
Date: Fri, 14 Mar 2025 12:16:34 +0000
Message-ID: <389754.c2724511984@nixpkgs.nixlore.dev>
In-Reply-To: <389754@nixpkgs.nixlore.dev>
References: <389754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389754#issuecomment-2724511984
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argh, this is a regression of #389455 (and #389467). Didn't notice that in my testing because I only tested gitlab itself and I should have run nixpkgs-review.
