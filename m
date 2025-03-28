From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_24.12_=E2=86=92_25.03?=
Date: Fri, 28 Mar 2025 19:20:11 +0000
Message-ID: <394082.c2762232105@nixpkgs.nixlore.dev>
In-Reply-To: <394082@nixpkgs.nixlore.dev>
References: <394082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394082#issuecomment-2762232105
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chuangzhu there is failure

```
       > ===> Compiling src/mod_s2s_bidi.erl failed
       >     \x{250C}\x{2500} src/mod_s2s_bidi.erl:
       >     \x{2502}
       >  75 \x{2502}      [#s2s_bidi_feature{}|Acc].
       >     \x{2502}       \x{2570}\x{2500}\x{2500} record s2s_bidi_feature undefined
       >
       >      \x{250C}\x{2500} src/mod_s2s_bidi.erl:
       >      \x{2502}
       >  118 \x{2502}      try xmpp:try_subtag(Pkt, #s2s_bidi_feature{}) of
       >      \x{2502}                               \x{2570}\x{2500}\x{2500} record s2s_bidi_feature undefined
       >
       >      \x{250C}\x{2500} src/mod_s2s_bidi.erl:
       >      \x{2502}
       >  119 \x{2502}   #s2s_bidi_feature{} ->
       >      \x{2502}   \x{2570}\x{2500}\x{2500} record s2s_bidi_feature undefined
       >
       >
       > make: *** [Makefile:220: src] Error 1
```
