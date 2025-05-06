From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Tue, 06 May 2025 21:33:40 +0000
Message-ID: <403234.c2856065502@nixpkgs.nixlore.dev>
In-Reply-To: <403234@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#issuecomment-2856065502
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Darwin machine either, but you can just use the build workflow in nixpkgs-review-gha (or something similar) to start a GitHub Actions runner which you can ssh into to test and debug your build. If it turns out that supporting Darwin would be non-trivial you can just set meta.platforms to linux only.
