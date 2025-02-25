From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf with nativeMessagingHosts
Date: Tue, 25 Feb 2025 16:02:04 +0000
Message-ID: <374882.c2682497861@nixpkgs.nixlore.dev>
In-Reply-To: <374882@nixpkgs.nixlore.dev>
References: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882#issuecomment-2682497861
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this is back now, except with this different error:
```
structuredAttrs is enabled
<stdin>: In function 'main':
<stdin>:43:6: error: #error makeCWrapper: Unknown argument --run
<stdin>:44:6: error: #error makeCWrapper: Unknown argument mkdir -p ${MOZ_HOME:-~/.mozilla}/native-messaging-hosts
<stdin>:45:6: error: #error makeCWrapper: Unknown argument --run
<stdin>:46:200: error: unterminated comment
<stdin>:46:6: error: #error makeCWrapper: Unknown argument ln -sfLt ${MOZ_HOME:-~/.mozilla}/native-messaging-hosts /nix/store/0kn2k5v66djm52zrs4rlbl3dhbidalps-tridactyl-native-0.4.1/lib/mozilla/native-messaging-hosts
<stdin>:42:5: error: expected declaration or statement at end of input
```
