From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer 2.8: segfault on startup
Date: Fri, 11 Oct 2024 01:19:53 +0000
Message-ID: <347719.c2406343121@nixpkgs.nixlore.dev>
In-Reply-To: <347719@nixpkgs.nixlore.dev>
References: <347719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347719#issuecomment-2406343121
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVMCreateTargetMachine seems to be unhappy but the issue is coming from Mesa.
