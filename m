From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 19 Feb 2025 18:44:15 +0000
Message-ID: <383163.c2669479670@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2669479670
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi: `litebrowser` works fine without adding `utf8proc` as a dependency. Does that prove that `utf8proc` should not be a  `propagatedBuildInput`?
