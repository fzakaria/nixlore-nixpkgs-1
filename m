From: "Byteingpython" <Byteingpython@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decent Sampler VST Error
Date: Thu, 28 Nov 2024 19:35:35 +0000
Message-ID: <349256.c2506686858@nixpkgs.nixlore.dev>
In-Reply-To: <349256@nixpkgs.nixlore.dev>
References: <349256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349256#issuecomment-2506686858
X-GitHub-Login: Byteingpython
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this error is not resolved. Bitwig still shows me the following errors:

```
/run/current-system/sw/lib/vst/DecentSampler.so

com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: Failed to load VST 2 plug-in /run/current-system/sw/lib/vst/DecentSampler.so: libnghttp2.so.14: cannot open shared object file: No such file or directory
-------------------------------------------------------------------

/run/current-system/sw/lib/vst3/DecentSampler.vst3

com.bitwig.flt.library.metadata.reader.exception.CouldNotReadMetadataException: could not read metadata: Failed to load VST 3 plug-in /run/current-system/sw/lib/vst3/DecentSampler.vst3: libnghttp2.so.14: cannot open shared object file: No such file or directory
-------------------------------------------------------------------
```
