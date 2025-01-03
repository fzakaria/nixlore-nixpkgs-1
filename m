From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: add nvjpeg support
Date: Fri, 03 Jan 2025 01:54:13 +0000
Message-ID: <370396.c2568600894@nixpkgs.nixlore.dev>
In-Reply-To: <370396@nixpkgs.nixlore.dev>
References: <370396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370396#issuecomment-2568600894
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > Python has a way to pass a different stdenv and CUDA packages are built using their own stdenv.
> > > > 
> > > > 
> > > > Please clarify what this means exactly. I don't know what "python has a different way to pass stdenv" means and when it comes to CUDA, should I make a separate package with the CUDA builder which only compiles the cuda kernels?
> > > 
> > > 
> > > https://github.com/NixOS/nixpkgs/blob/a981ebf8bbcf8abf26b12c6afa79682e08bdbabe/pkgs/development/python-modules/vllm/default.nix#L64
> > 
> > 
> > Alright, try now
> 
> It's in the queue to run overnight here.
> 
> ![image](https://private-user-images.githubusercontent.com/15693688/399842470-da4a14d6-f3e1-442a-9c1f-53db999b3c56.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MzU4NjkzMTYsIm5iZiI6MTczNTg2OTAxNiwicGF0aCI6Ii8xNTY5MzY4OC8zOTk4NDI0NzAtZGE0YTE0ZDYtZjNlMS00NDJhLTljMWYtNTNkYjk5OWIzYzU2LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAxMDMlMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMTAzVDAxNTAxNlomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWY2ZDMwOGQ0Yjk1ODA2ZTlmN2IxNTc2Mzc5NGMwOGY5YzYzZmVhNjJjNDA4OTIxZDVmNjhmNzhkNGZjNDliMmMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.c-vmobEGOsXotBHx0hp-829RyPdPc67o2foHVRuCNNM)

It built for me! Thanks for the suggestion. I will get to your changes, fix the merge conflict, then you can review it tomorrow.
