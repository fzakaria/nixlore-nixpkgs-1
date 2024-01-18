From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 09:03:09 +0000
Message-ID: <281576.c1898065968@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-1898065968
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker thanks! I actually arrived at the same conclusion yesterday, in my bed :sweat_smile: because I had the issue before with a script unrelated to Nix but with `clean_actions` that would work mostly the same way. I think what I did there was just to quote the command, like `cleanup_actions+=("git foo bar baz")`, and that would work. It's really not very important, but I'm going to try that, just out of curiosity :slightly_smiling_face: 

I'll do a last pass and set as ready for review
