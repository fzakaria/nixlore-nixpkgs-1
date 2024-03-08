From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] hugin: add patches for CVE-2024-25442, CVE-2024-25443, CVE-2024-25445, CVE-2024-25446
Date: Fri, 08 Mar 2024 21:14:27 +0000
Message-ID: <291240.c1986428360@nixpkgs.nixlore.dev>
In-Reply-To: <291240@nixpkgs.nixlore.dev>
References: <291240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291240#issuecomment-1986428360
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is an issue somewhere with the changes. I tested with a couple images and `hugin` seems to block when aligning the images. I did not see a specific error in the logs :/ . Also, I do not have the issue with the version currently on `master` or `release-23.11`.
