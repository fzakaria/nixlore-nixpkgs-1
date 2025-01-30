From: "TheToto" <TheToto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anyconnect
Date: Thu, 30 Jan 2025 17:51:03 +0000
Message-ID: <306647.c2625184519@nixpkgs.nixlore.dev>
In-Reply-To: <306647@nixpkgs.nixlore.dev>
References: <306647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306647#issuecomment-2625184519
X-GitHub-Login: TheToto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to make it work, but the app quit silently.

``` 
janv. 30 18:42:42 pc-nixos csc_ui[421279]: Function: setSignatureBuffer File: ../../vpn/Common/SignFile.cpp Line: 1829 Invoked Function: CCodeSignTlv::SetCodeSignTlv Return Code: -32440310 (0xFE11000A) Description: TLV_ERROR_INVALID_BUFFER
janv. 30 18:42:42 pc-nixos csc_ui[421279]: Function: Open File: ../../vpn/Common/SignFile.cpp Line: 203 Invoked Function: CSignFile::setSignatureBuffer Return Code: -32440310 (0xFE11000A) Description: TLV_ERROR_INVALID_BUFFER
janv. 30 18:42:42 pc-nixos csc_ui[421279]: Function: ExtractTLV_File File: ../../vpn/CommonCrypt/VerifyFileSignatureOpenSSL.cpp Line: 452 Invoked Function: CSignFile::Open Return Code: -32440310 (0xFE11000A) Description: TLV_ERROR_INVALID_BUFFER
janv. 30 18:42:42 pc-nixos csc_ui[421279]: Function: IsValid File: ../../vpn/CommonCrypt/VerifyFileSignatureOpenSSL.cpp Line: 154 Invoked Function: ExtractTLV_File Return Code: -32440310 (0xFE11000A) Description: TLV_ERROR_INVALID_BUFFER File (/nix/store/6ibc4qashr8mpv3syr0rhrn8pmhwlphi-cisco-secure-client/bin/vpnui)
```

I think it doesn't like being patched
