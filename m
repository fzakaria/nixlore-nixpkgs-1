From: "dudozermaks" <dudozermaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Flutter Flake
Date: Thu, 30 Nov 2023 13:12:06 +0000
Message-ID: <267263.c1833761972@nixpkgs.nixlore.dev>
In-Reply-To: <267263@nixpkgs.nixlore.dev>
References: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263#issuecomment-1833761972
X-GitHub-Login: dudozermaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, I don't know where this issue is coming from. Maybe you have another Android SDK installed system-wide? See, in `flake.nix` we have installed the Android Platform version 33. Could you please send the output of `ls /nix/store/ygxvbchm0q2dilfakgvy6srjvkxma26p-androidsdk/libexec/android-sdk/platforms`? normally it should look like this:
`android-28  android-33` (both directories)
