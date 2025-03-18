From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working
Date: Tue, 18 Mar 2025 00:51:58 +0000
Message-ID: <353882.c2731294112@nixpkgs.nixlore.dev>
In-Reply-To: <353882@nixpkgs.nixlore.dev>
References: <353882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353882#issuecomment-2731294112
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@duckduckgrayduck Hi, this is the issue tracker of Nixpkgs, not the tracker of yt-dlp. In #370324 we [patched](https://github.com/NixOS/nixpkgs/pull/370324/files#diff-387b1a701962e93cbf4e0662326d8d0e01f8942d908e993eadf40c1154f28829R83) yt-dlp to allow >= 0.7.4. You may want to check the issue tracker of yt-dlp (https://github.com/yt-dlp/yt-dlp/issues/), or use curl_cffi versions 0.5.10, 0.7.0 and 0.7.1 as specified in https://github.com/yt-dlp/yt-dlp/blob/master/yt_dlp/networking/_curlcffi.py#L36
