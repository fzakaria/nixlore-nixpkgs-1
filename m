From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rawrr: make mono available
Date: Fri, 12 Apr 2024 12:53:06 +0000
Message-ID: <303458.c2051706072@nixpkgs.nixlore.dev>
In-Reply-To: <303458@nixpkgs.nixlore.dev>
References: <303458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303458#issuecomment-2051706072
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this on x86-linux when trying to load the package:
```
> library(rawrr)
'ThermoFisher.CommonCore.BackgroundSubtraction.dll' is missing.
'ThermoFisher.CommonCore.Data.dll' is missing.
'ThermoFisher.CommonCore.MassPrecisionEstimator.dll' is missing.
'ThermoFisher.CommonCore.RawFileReader.dll' is missing.
'ThermoFisher.CommonCore.*.dll' files are not available on the system.
Run 'rawrr::installRawFileReaderDLLs()' or setenv MONO_PATH to the location where the assemblies are located.
For more information, type '?ThermoFisher'.
Package 'rawrr' version 1.10.2 using
RawFileReader reading tool. Copyright <U+00A9> 2016 by Thermo Fisher Scientific, Inc. All rights reserved.
```
is this another issue or is the fix not working as expected?
