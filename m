From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Thu, 29 Aug 2024 13:33:14 +0000
Message-ID: <310234.c2317673758@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2317673758
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder, the fix is to add `${getLib cuda_cudart}/lib` to DT_RUNPATH.

RE: "revert getOutput"
The change was reintroduced in https://github.com/NixOS/nixpkgs/pull/323056
