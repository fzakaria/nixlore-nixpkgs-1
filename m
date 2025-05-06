From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: usbguard
Date: Tue, 06 May 2025 23:14:11 +0000
Message-ID: <404704.c2856450223@nixpkgs.nixlore.dev>
In-Reply-To: <404704@nixpkgs.nixlore.dev>
References: <404704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404704#issuecomment-2856450223
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be related to upstream issue https://github.com/USBGuard/usbguard/issues/649 (Incompatible with protobuf 30.0), which is addressed in upstream PR https://github.com/USBGuard/usbguard/pull/650 (Adapt for protobuf 30.0 API changes).

There is currenly no new release, but an issue asking for a new relase at https://github.com/USBGuard/usbguard/issues/663.
