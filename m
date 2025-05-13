From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcevcdec: 3.3.5 -> 3.3.7
Date: Tue, 13 May 2025 16:08:48 +0000
Message-ID: <403935.c2877143178@nixpkgs.nixlore.dev>
In-Reply-To: <403935@nixpkgs.nixlore.dev>
References: <403935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403935#issuecomment-2877143178
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, but version_files.py only seems to be used at all if `VN_SDK_BUILD_DETAILS` is enabled (https://github.com/v-novaltd/LCEVCdec/commit/aae588337b9de3a181f363101f319682b8852bd8#diff-92a32013e54a151a5f09bf8f8e69a7cf757ffe724453dfb53cd1bbf0e30a510fR139-R161)
