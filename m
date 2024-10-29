From: "ashhhleyyy" <ashhhleyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule: cannot build projects using blazor webassembly
Date: Tue, 29 Oct 2024 01:33:53 +0000
Message-ID: <351892.c2442984126@nixpkgs.nixlore.dev>
In-Reply-To: <351892@nixpkgs.nixlore.dev>
References: <351892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351892#issuecomment-2442984126
X-GitHub-Login: ashhhleyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I've tested `-p:SelfContained=`, and it still interprets it as the property being set (presumably to `false`)
Having `selfContainedBuild = null;` feels like a reasonable solution to me
