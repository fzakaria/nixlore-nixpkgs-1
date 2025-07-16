From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] libxml2: add patch for 5 CVEs
Date: Wed, 16 Jul 2025 18:19:16 +0000
Message-ID: <425246.c3079761333@nixpkgs.nixlore.dev>
In-Reply-To: <425246@nixpkgs.nixlore.dev>
References: <425246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425246#issuecomment-3079761333
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, 2.14.5 released, with four new CVEs:

CVE-2025-49794, CVE-2025-49796: https://gitlab.gnome.org/GNOME/libxml2/-/commit/f7ebc65f05bffded58d1e1b2138eb124c2e44f21
CVE-2025-49795: https://gitlab.gnome.org/GNOME/libxml2/-/commit/c24909ba2601848825b49a60f988222da3019667
CVE-2025-6170: https://gitlab.gnome.org/GNOME/libxml2/-/commit/c340e419505cf4bf1d9ed7019a87cc00ec200434

Do we try picking those patches too? I am honestly not sure at this point...
