From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llhttp: 9.2.1 -> 9.3.0
Date: Fri, 23 May 2025 22:20:38 +0000
Message-ID: <406115.r2865826264@nixpkgs.nixlore.dev>
In-Reply-To: <406115@nixpkgs.nixlore.dev>
References: <406115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406115#pullrequestreview-2865826264
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opendht now tries to download llhttp at build time

```
[ 11%] Creating directories for 'llhttp-local-populate'
[ 22%] Performing download step (download, verify and extract) for 'llhttp-local-populate'
-- Downloading...
   dst='/build/source/build/_deps/llhttp-local-subbuild/llhttp-local-populate-prefix/src/v9.2.0.tar.gz'
   timeout='none'
   inactivity timeout='none'
-- Using src='https://github.com/nodejs/llhttp/archive/refs/tags/release/v9.2.0.tar.gz'
```
[full log](https://paste.fliegendewurst.eu/Q8LKua.log)
