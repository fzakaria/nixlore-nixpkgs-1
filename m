From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tensoflow-bin: unsupported configuration: x86_64-darwin_312` / `beets-2.0.0` evaluation error
Date: Tue, 19 Nov 2024 19:10:44 +0000
Message-ID: <356030.c2486535871@nixpkgs.nixlore.dev>
In-Reply-To: <356030@nixpkgs.nixlore.dev>
References: <356030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356030#issuecomment-2486535871
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I just encountered this comment at #327844 :
> 
> > Note: As the binaries seem to be missing, I have disabled x86_64-darwin support.

That they are missing is [intentional](https://www.tensorflow.org/install/pip?lang=python3#package_location):

> Caution: TensorFlow 2.16 was the last TensorFlow release that supported macOS x86

@GaetanLepage Should we keep tensorflow at 2.16 on x86_64-darwin?
