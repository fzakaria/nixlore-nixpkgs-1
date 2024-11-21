From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Thu, 21 Nov 2024 01:58:14 +0000
Message-ID: <355847.c2489906776@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2489906776
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor problem: https://github.com/NixOS/nixpkgs/actions/runs/11940360927/job/33282898414#step:5:334

Should be fixable by just decreasing chunkSize here though: https://github.com/NixOS/nixpkgs/blob/43c3e8ba3184cc02ee0df7c47d4dcf016de03ec7/.github/workflows/eval.yml#L92-L93 :)
