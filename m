From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.9 -> 1.7.0.0
Date: Wed, 04 Jun 2025 16:57:40 +0000
Message-ID: <412616.c2940755896@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616#issuecomment-2940755896
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: commenting out these lines (https://github.com/evilsocket/opensnitch/blob/ffb76683aa804e7052013dbab7132a31239a09dc/daemon/core/ebpf.go#L23-L25) makes it work. So something is wrong with our ebpf path we supply in the module i think!
