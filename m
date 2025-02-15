From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Sat, 15 Feb 2025 17:52:24 +0000
Message-ID: <381219.c2661023744@nixpkgs.nixlore.dev>
In-Reply-To: <381219@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#issuecomment-2661023744
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to ask thee smart person @trofi to maybe help us in this matter if they want to do so.
The flac maintainer [asked](https://github.com/xiph/flac/issues/806) how are the checks invoked and if we can disable the multitreading on them; responding with `doCheck = true;` did not seem very useful and I have no idea where the definition for `doCheck` is since I've searched the whole nixpkgs and I'm not seeing it.
![image](https://github.com/user-attachments/assets/73bc0d83-2d6a-4829-b589-3fa39de4034b)
The only thing I thought of was maybe setting `enableParallelBuilding = false;`, but I don't know if that affects the checks as well.
