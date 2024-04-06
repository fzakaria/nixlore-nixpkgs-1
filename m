From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 06 Apr 2024 02:20:34 +0000
Message-ID: <301949.c2040890398@nixpkgs.nixlore.dev>
In-Reply-To: <301949@nixpkgs.nixlore.dev>
References: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949#issuecomment-2040890398
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really only contributed a rather trivial fix to the onnxruntume build, I don't know very much about onnx.

But in general with these AI things, I found that quite often it's only the test that at up. Do you know where your build hangs? There is a chance that some tests would run in reasonable time if they had GPU acceleration, but take _much_ longer even on powerful CPUs. I think I had that with some other AI package that I first thought was hanging in an infinite loop. But then it did finish after running several hours single-threaded on a very recent CPU :shrug:
