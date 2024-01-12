From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llef: init at unstable-2023-10-18
Date: Fri, 12 Jan 2024 19:50:33 +0000
Message-ID: <261840.c1889865909@nixpkgs.nixlore.dev>
In-Reply-To: <261840@nixpkgs.nixlore.dev>
References: <261840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261840#issuecomment-1889865909
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the code responsible for finding debugserver, if it's not explicitly set with `LLDB_DEBUGSERVER_PATH` https://github.com/llvm/llvm-project/blob/882b4fccd26264be15aed5ec531ab6c879d8cc2a/lldb/source/Plugins/Process/gdb-remote/GDBRemoteCommunication.cpp#L914-L944
