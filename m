From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 06 Apr 2024 18:03:05 +0000
Message-ID: <301949.c2041152831@nixpkgs.nixlore.dev>
In-Reply-To: <301949@nixpkgs.nixlore.dev>
References: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949#issuecomment-2041152831
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that made me able to build it is `enableParallelBuilding = false;`, over 2 hours.

I took a screenshot of the memory profile during the build which I found funny
![onnxruntime](https://github.com/NixOS/nixpkgs/assets/886074/6d131758-3b5c-4a92-a743-1cf0f5ce0f72)

I dont have anything actionable in mind so I will close this. Thanks for the help and suggestion @autrimpo . Just knowing that you were able to build was enough to get me going.
