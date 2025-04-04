From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 4.3 -> 4.4
Date: Fri, 04 Apr 2025 00:50:25 +0000
Message-ID: <395460.c2777300263@nixpkgs.nixlore.dev>
In-Reply-To: <395460@nixpkgs.nixlore.dev>
References: <395460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395460#issuecomment-2777300263
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh  Yes, the patch needs to be remade because the code that the patch deletes is still there.

https://github.com/whoozle/android-file-transfer-linux/blob/a1963af87b02344b692c2167024ae48b7815b3c2/CMakeLists.txt#L257-L265
