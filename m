From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: 2.5.0 -> 2.5.2
Date: Tue, 27 Feb 2024 22:05:44 +0000
Message-ID: <291683.c1967703422@nixpkgs.nixlore.dev>
In-Reply-To: <291683@nixpkgs.nixlore.dev>
References: <291683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291683#issuecomment-1967703422
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting to draft: might have caused `ghostscript`  and `python3.11-pillow` build failures like:

```
./base/sjpx_openjpeg.c:763:13: error: too few arguments to function 'opj_stream_set_user_data'
  763 |             opj_stream_set_user_data(state->stream, &(state->sb));
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
```
