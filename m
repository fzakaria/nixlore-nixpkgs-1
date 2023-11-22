From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interaction between the accelerator back-end (CUDA and ROCm) support flags
Date: Wed, 22 Nov 2023 01:12:48 +0000
Message-ID: <268919.c1821936052@nixpkgs.nixlore.dev>
In-Reply-To: <268919@nixpkgs.nixlore.dev>
References: <268919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268919#issuecomment-1821936052
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not sure I understand the priority thing. What's the use case for having priority flags on build options? Shouldn't the build always execute with the configuration it's given?
