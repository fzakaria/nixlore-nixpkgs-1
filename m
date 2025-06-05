From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otb: include legacy vcl header file
Date: Thu, 05 Jun 2025 20:07:14 +0000
Message-ID: <410844.c2946000862@nixpkgs.nixlore.dev>
In-Reply-To: <410844@nixpkgs.nixlore.dev>
References: <410844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410844#issuecomment-2946000862
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not dig much into the "itkMacro.h" header file which is complicate to investigate.
However by adding "itkMacro.h" in "otbMosaicFunctors.h" do fix build failure on my local machine.

@imincik can you have a try with this commit https://github.com/NixOS/nixpkgs/pull/410844/commits/f29cb15f33d3b4e5f4378ae1849dffb9d7e7bd7f.
