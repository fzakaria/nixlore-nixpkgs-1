From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: 4.6.2 -> 4.6.3
Date: Sun, 23 Feb 2025 19:31:54 +0000
Message-ID: <378697.c2677075083@nixpkgs.nixlore.dev>
In-Reply-To: <378697@nixpkgs.nixlore.dev>
References: <378697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378697#issuecomment-2677075083
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Noticed this in the release notes:

https://techdocs.broadcom.com/us/en/vmware-cis/vsphere/vsphere-sdks-tools/8-0/release-notes/vmware-ovf-tool/vmware-ovf-tool-463-release-notes.html

> These constituent open source components were upgraded: openssl to version 3.0.13 (and 1.0.2zj for Apache Xerces), curl to 8.7, nghttp2 to 1.61, and zlib to 1.3.1.

The macOS version still looks for an OpenSSL 1 binary. :-(
