From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zstd: migrate to pyproject
Date: Fri, 11 Dec 2026 22:12:22 +0000
Message-ID: <531451.r6307444713@nixpkgs.nixlore.dev>
In-Reply-To: <531451@nixpkgs.nixlore.dev>
References: <531451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531451#pullrequestreview-6307444713
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
--- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3
+++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3
│   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib
├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib
│ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14
│ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14
│ │ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages
│ │ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages
│ │ │ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info
│ │ │ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info
│ │ │ │ │   --- /nix/store/kf9kcjvz2x1lz4mj8gi4wdxpw008ya19-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/dwgkmb0ikm8vg31irh3ywj47zllsskyh-python3.14-zstd-1.5.7.3/lib/python3.14/site-packages/zstd-1.5.7.3.dist-info/RECORD
│ │ │ │ │ @@ -1,6 +1,6 @@
│ │ │ │ │  zstd-1.5.7.3.dist-info/METADATA,sha256=L1FzGYQ-po0i_5uLMzYSGsDCFR6utH-nZGEsJCgpUm0,29487
│ │ │ │ │  zstd-1.5.7.3.dist-info/RECORD,,
│ │ │ │ │  zstd-1.5.7.3.dist-info/WHEEL,sha256=sKJkxx9kzGnS2AMgqhPd2mLAXHg9xh02rMSdVE3hE9A,104
│ │ │ │ │  zstd-1.5.7.3.dist-info/licenses/LICENSE,sha256=A_byUM9rQx6EXwW0ZpyOoWagiM-m96eBsAQlTo2z6iw,1320
│ │ │ │ │  zstd-1.5.7.3.dist-info/top_level.txt,sha256=DhQX04hbm3dWgbCywpue8ejkkSuxZjpZGkVlo8ca-jM,5
│ │ │ │ │ -zstd.cpython-314-x86_64-linux-gnu.so,sha256=vsKSnmIxizMQ-QJGmZZZXzADoVQnGnOljFKckJwDIfQ,76160
│ │ │ │ │ +zstd.cpython-314-x86_64-linux-gnu.so,sha256=bCAaTQZt87L-dMYvt8VRFp2vTBFXDwPbHdbhtWWAjgs,76160
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
