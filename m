From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkpointBuildTools: mkCheckpointedBuild -> mkCheckpointBuild
Date: Mon, 08 Jan 2024 11:58:33 +0000
Message-ID: <279487.c1880864428@nixpkgs.nixlore.dev>
In-Reply-To: <279487@nixpkgs.nixlore.dev>
References: <279487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279487#issuecomment-1880864428
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg build tests.checkpoint-build
> 
> Btw maybe that should become `tests.checkpointBuildTools`

The test rename is implemented! Waiting for ofborg, I think it knows how to find the new test! Update: no it does not, ofborg manually summoned.
