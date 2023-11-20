From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch: broken with config.rocmSupport = true
Date: Mon, 20 Nov 2023 16:13:01 +0000
Message-ID: <268736.c1819366356@nixpkgs.nixlore.dev>
In-Reply-To: <268736@nixpkgs.nixlore.dev>
References: <268736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268736#issuecomment-1819366356
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next issue is torchaudio and other torch-cpp_extensions which would now need to optionally include the respective rocm dependencies (rocblas etc)
