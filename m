From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Wed, 02 Jul 2025 23:47:30 +0000
Message-ID: <420855.c3029705566@nixpkgs.nixlore.dev>
In-Reply-To: <420855@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#issuecomment-3029705566
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your suggestions @cameronraysmith. I have made some changes to keep SIMD enabled on x86_64. I have also ensured we don't pass several C++ mode flags.

In principle, this now builds on all Unix platforms. I have tested darwin using GitHub Actions. Review, and once ready we can squash & merge into NixPkgs.
