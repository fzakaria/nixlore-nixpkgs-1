From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate filesets to doc-comment format
Date: Mon, 29 Apr 2024 20:14:08 +0000
Message-ID: <303811.c2083580274@nixpkgs.nixlore.dev>
In-Reply-To: <303811@nixpkgs.nixlore.dev>
References: <303811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303811#issuecomment-2083580274
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DanielSidhion I'll add the indentation fixes to the tooling. Most of it was done manually anyways. I dont have tooling to automatically migrate structured arguments.
This is still an open question, so i did it by hand. 

We must manually revise the file now. Migration cannot run twice. Maybe i should add a markdown formatter, but had bad experience in nixdoc with it. I'll think about the formatting issues.
