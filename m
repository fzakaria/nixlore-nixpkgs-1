From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.9 -> 0.3.10
Date: Wed, 11 Sep 2024 18:17:27 +0000
Message-ID: <326867.c2344369991@nixpkgs.nixlore.dev>
In-Reply-To: <326867@nixpkgs.nixlore.dev>
References: <326867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326867#issuecomment-2344369991
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Do you think it would be best to keep `ollama-cuda` at 0.3.5 and `ollama` at 0.3.10? I think it was [0.3.7](https://github.com/ollama/ollama/releases/tag/v0.3.7) that [made some changes to how it handles gpu related libraries](https://github.com/ollama/ollama/compare/v0.3.6..v0.3.7#diff-86f3a15d5d1f64061f2d250a9af83e3d23a4bbac7de464636c61fb18051304b6), which may have broken something in the nix package. It may be fixable, though; I can't tell yet.
