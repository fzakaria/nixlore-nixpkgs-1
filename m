From: "vhdirk" <vhdirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: fails due to permission denied
Date: Wed, 14 May 2025 09:25:31 +0000
Message-ID: <405066.c2879478434@nixpkgs.nixlore.dev>
In-Reply-To: <405066@nixpkgs.nixlore.dev>
References: <405066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405066#issuecomment-2879478434
X-GitHub-Login: vhdirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I have the exact same issue, but using flutter from nixpkgs I always get this error:

```
error: Target release_unpack_ios failed: Exception: Failed to codesign /Users/user/Library/Developer/Xcode/DerivedData/Runner-hfrztgizfnknplbzddnjiqcpvxfa/Build/Intermediates.noindex/ArchiveIntermediates/Runner/BuildProductsPath/Release-iphoneos/Flutter.framework/Flutter with identity XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX.
```

Since this does work using flutter in my homedir, I would not be surprised this would also stem from a permission issue.
