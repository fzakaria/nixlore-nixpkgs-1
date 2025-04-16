From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: lcevcdec.lib
Date: Wed, 16 Apr 2025 21:00:05 +0000
Message-ID: <399254.c2810782977@nixpkgs.nixlore.dev>
In-Reply-To: <399254@nixpkgs.nixlore.dev>
References: <399254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399254#issuecomment-2810782977
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to patch at least https://github.com/v-novaltd/LCEVCdec/blob/bf7e0d91c969502e90a925942510a1ca8088afec/cmake/tools/version_files.py#L221 and https://github.com/v-novaltd/LCEVCdec/blob/bf7e0d91c969502e90a925942510a1ca8088afec/cmake/tools/version_files.py#L36
