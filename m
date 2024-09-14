From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Sat, 14 Sep 2024 13:54:05 +0000
Message-ID: <300764.c2351000025@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#issuecomment-2351000025
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work you all put into this 👍🏼 
I stumbled upon this pr because the ffmpegs crop filter is not supported by vaapi and I searched for an alternative. Using amf made my life so much easier because I dont have to find out how to crop with cpu and then encode with gpu afterwards. 

Additionally using CPU Decoding + AMF GPU encoding is ~1.5x faster than GPU Decoding + GPU Encoding with VAAPI
