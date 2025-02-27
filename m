From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.moviepy` build failure on x86_64-linux as of `21931cc8`
Date: Thu, 27 Feb 2025 18:26:43 +0000
Message-ID: <385450.c2688768623@nixpkgs.nixlore.dev>
In-Reply-To: <385450@nixpkgs.nixlore.dev>
References: <385450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385450#issuecomment-2688768623
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

60s is apparently not enough #382140. I would suggest 600s
