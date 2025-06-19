From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discordchatexporter-desktop: 2.44.2 -> 2.46
Date: Thu, 19 Jun 2025 07:06:54 +0000
Message-ID: <418085.patch.f1f90321301c@nixpkgs.nixlore.dev>
In-Reply-To: <418085@nixpkgs.nixlore.dev>
References: <418085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418085/commits/f1f90321301c974b565111e2f99f4439adb16709
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switches to deps.json as deps.nix is deprecated
---
 .../di/discordchatexporter-desktop/deps.json  | 247 +++++++++++++++++
 .../di/discordchatexporter-desktop/deps.nix   | 257 ------------------
 .../discordchatexporter-desktop/package.nix   |   6 +-
 3 files changed, 250 insertions(+), 260 deletions(-)
 create mode 100644 pkgs/by-name/di/discordchatexporter-desktop/deps.json
 delete mode 100644 pkgs/by-name/di/discordchatexporter-desktop/deps.nix

diff --git a/pkgs/by-name/di/discordchatexporter-desktop/deps.json b/pkgs/by-name/di/discordchatexporter-desktop/deps.json
new file mode 100644
index 000000000000..b98ae7bcd026
--- /dev/null
+++ b/pkgs/by-name/di/discordchatexporter-desktop/deps.json
@@ -0,0 +1,247 @@
+[
+  {
+    "pname": "AdvancedStringBuilder",
+    "version": "0.1.1",
+    "hash": "sha256-pLixGUct2lQnSeckSHVnIEoGfsvz3gkA914QSHdaheE="
+  },
+  {
+    "pname": "AngleSharp",
+    "version": "1.2.0",
+    "hash": "sha256-l8+Var9o773VL6Ybih3boaFf9sYjS7eqtLGd8DCIPsk="
+  },
+  {
+    "pname": "AsyncImageLoader.Avalonia",
+    "version": "3.3.0",
+    "hash": "sha256-blhfKI+vX+ojT2cOvSHu3Kp2CuxvhW/l+as88Dia4bA="
+  },
+  {
+    "pname": "AsyncKeyedLock",
+    "version": "7.1.6",
+    "hash": "sha256-gOQsgLNJVoXoVOJ6cbMgCobrWJ3VHgf9GYaiPdU5nfw="
+  },
+  {
+    "pname": "Avalonia",
+    "version": "11.3.0",
+    "hash": "sha256-Hot4dWkrP5x+JzaP2/7E1QOOiXfPGhkvK1nzBacHvzg="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.22045.20230930",
+    "hash": "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "0.0.31",
+    "hash": "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA="
+  },
+  {
+    "pname": "Avalonia.Controls.ColorPicker",
+    "version": "11.3.0",
+    "hash": "sha256-ee3iLrn8OdWH6Mg01p93wYMMCPXS25VM/uZeQWEr+k0="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "11.3.0",
+    "hash": "sha256-XZXmsKrYCOEWzFUbnwNKvEz5OCD/1lAPi+wM4BiMB7I="
+  },
+  {
+    "pname": "Avalonia.Diagnostics",
+    "version": "11.3.0",
+    "hash": "sha256-jO8Fs9kfNGsoZ87zQCxPdn0tyWHcEdgBRIpzkZ0ceM0="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "11.3.0",
+    "hash": "sha256-nWIW3aDPI/00/k52BNU4n43sS3ymuw+e97EBSsjjtU4="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "11.3.0",
+    "hash": "sha256-l6gcCeGd422mLQgVLp2sxh4/+vZxOPoMrxyfjGyhYLs="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "11.3.0",
+    "hash": "sha256-7ytabxzTbPLR3vBCCb7Z6dYRZZVvqiDpvxweOYAqi7I="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "11.3.0",
+    "hash": "sha256-p+mWsyrYsC9PPhNjOxPZwarGuwmIjxaQ4Ml/2XiEuEc="
+  },
+  {
+    "pname": "Avalonia.Themes.Simple",
+    "version": "11.3.0",
+    "hash": "sha256-F2DMHskmrJw/KqpYLHGEEuQMVP8T4fXgq5q3tfwFqG0="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "11.3.0",
+    "hash": "sha256-Ltf6EuL6aIG+YSqOqD/ecdqUDsuwhNuh+XilIn7pmlE="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "11.3.0",
+    "hash": "sha256-QOprHb0HjsggEMWOW7/U8pqlD8M4m97FeTMWlriYHaU="
+  },
+  {
+    "pname": "Cogwheel",
+    "version": "2.1.0",
+    "hash": "sha256-Gby3JWUOSgQQmTLZfiItGdjE95GoZ/Cfqfp1CsWyS5g="
+  },
+  {
+    "pname": "CommunityToolkit.Mvvm",
+    "version": "8.4.0",
+    "hash": "sha256-a0D550q+ffreU9Z+kQPdzJYPNaj1UjgyPofLzUg02ZI="
+  },
+  {
+    "pname": "CSharpier.MsBuild",
+    "version": "1.0.2",
+    "hash": "sha256-BAwwMhv1EIK3RK7fAvIdSDNNzd8rv9PnKy6RN9x0FNo="
+  },
+  {
+    "pname": "Deorcify",
+    "version": "1.1.0",
+    "hash": "sha256-R3V/9z/dP0LyhMNh+SiHD5j+XGr/DxPo4qwaKB+Fbak="
+  },
+  {
+    "pname": "DialogHost.Avalonia",
+    "version": "0.9.2",
+    "hash": "sha256-mDF1CM06p16xtxYg7wo8oJMF0QgMsPPAeQL2d22dhyc="
+  },
+  {
+    "pname": "Gress",
+    "version": "2.1.1",
+    "hash": "sha256-k5EbB4xOWoTCurtIuIx7t3obpWQKQCb7gEZQD6kLf+s="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.3",
+    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "7.3.0.3",
+    "hash": "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "7.3.0.3",
+    "hash": "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "7.3.0.3",
+    "hash": "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "7.3.0.3",
+    "hash": "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I="
+  },
+  {
+    "pname": "JsonExtensions",
+    "version": "1.2.0",
+    "hash": "sha256-vhuDDUSzDS5u9dfup0qk6j7Vc9i8Wyo7dBivpVaEpDw="
+  },
+  {
+    "pname": "Material.Avalonia",
+    "version": "3.9.2",
+    "hash": "sha256-CZRVo/i3qUE5Qj7H2yCrtV8ThDOfjMWTyGHLm0/Bajw="
+  },
+  {
+    "pname": "Material.Icons",
+    "version": "2.2.0",
+    "hash": "sha256-Gw2a7oXicf3yQKEgRdwBJ0DubMvf8iEkn6GtcLF9zJM="
+  },
+  {
+    "pname": "Material.Icons.Avalonia",
+    "version": "2.2.0",
+    "hash": "sha256-RkYaULaVMjm2HJV23gGRHomv6jI0dE/lIk1AWwkWJKA="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.0",
+    "hash": "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "9.0.5",
+    "hash": "sha256-bky3VrH7nsQPt9eqxd+FszXMVMyPQj3ku4/64rFKax0="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "9.0.5",
+    "hash": "sha256-JSGmzV9CdZaRIBDbnUXCMlrIk2oVnrQSCL79xoNmjeY="
+  },
+  {
+    "pname": "Onova",
+    "version": "2.6.13",
+    "hash": "sha256-PmFGRd9bRBxAQOsNiH4nCYGnFNoDtvdepu5YP5w89N4="
+  },
+  {
+    "pname": "Polly",
+    "version": "8.5.2",
+    "hash": "sha256-IrN06ddOIJ0VYuVefe3LvfW0kX20ATRQkEBg9CBomRA="
+  },
+  {
+    "pname": "Polly.Core",
+    "version": "8.5.2",
+    "hash": "sha256-PAwsWqrCieCf/7Y87fV7XMKoaY2abCQNtI+4oyyMifk="
+  },
+  {
+    "pname": "RazorBlade",
+    "version": "0.9.0",
+    "hash": "sha256-kRGu0yu1seX60+NwcrD6qlO9+jFzTfXwRYyf42l9y6Y="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "2.88.9",
+    "hash": "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "2.88.9",
+    "hash": "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+  },
+  {
+    "pname": "Superpower",
+    "version": "3.0.0",
+    "hash": "sha256-5MNmhBDYyOs+sTH364Qdn+Ck328BAQaVC1KMQ7yK2Vw="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "8.0.0",
+    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.21.2",
+    "hash": "sha256-gaK/5aAummyin6ptnhaJbnA0ih4+2xADrtrLfFbHwYI="
+  },
+  {
+    "pname": "WebMarkupMin.Core",
+    "version": "2.19.0",
+    "hash": "sha256-YB7zm1h8/+dlCjNNOYnnyrVMWG9G6KHlFcXvjtbhl6w="
+  },
+  {
+    "pname": "YoutubeExplode",
+    "version": "6.5.4",
+    "hash": "sha256-5sexIiBj5XP9rP5DA0NQ+vHJ9lpjwp00EvVux901WLc="
+  }
+]
diff --git a/pkgs/by-name/di/discordchatexporter-desktop/deps.nix b/pkgs/by-name/di/discordchatexporter-desktop/deps.nix
deleted file mode 100644
index eb81ddf36d81..000000000000
--- a/pkgs/by-name/di/discordchatexporter-desktop/deps.nix
+++ /dev/null
@@ -1,257 +0,0 @@
-# This file was automatically generated by passthru.fetch-deps.
-# Please dont edit it manually, your changes might get overwritten!
-# TODO: This format file is obsolete, consider migrating to JSON.
-
-{ fetchNuGet }:
-[
-  (fetchNuGet {
-    pname = "AdvancedStringBuilder";
-    version = "0.1.1";
-    hash = "sha256-pLixGUct2lQnSeckSHVnIEoGfsvz3gkA914QSHdaheE=";
-  })
-  (fetchNuGet {
-    pname = "AngleSharp";
-    version = "1.2.0";
-    hash = "sha256-l8+Var9o773VL6Ybih3boaFf9sYjS7eqtLGd8DCIPsk=";
-  })
-  (fetchNuGet {
-    pname = "AsyncImageLoader.Avalonia";
-    version = "3.3.0";
-    hash = "sha256-blhfKI+vX+ojT2cOvSHu3Kp2CuxvhW/l+as88Dia4bA=";
-  })
-  (fetchNuGet {
-    pname = "AsyncKeyedLock";
-    version = "7.1.4";
-    hash = "sha256-Q1iyq3j/zLDcGdAwMzTrf/L/DN3SJAT+lpX3yBwJ2+o=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia";
-    version = "11.2.5";
-    hash = "sha256-DGTMzInnfvJUJWu2SXiRBercxxe1/paQkSlBHMahp4g=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Angle.Windows.Natives";
-    version = "2.1.22045.20230930";
-    hash = "sha256-RxPcWUT3b/+R3Tu5E5ftpr5ppCLZrhm+OTsi0SwW3pc=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.BuildServices";
-    version = "0.0.31";
-    hash = "sha256-wgtodGf644CsUZEBIpFKcUjYHTbnu7mZmlr8uHIxeKA=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Controls.ColorPicker";
-    version = "11.2.5";
-    hash = "sha256-gWGIqXrac0fOnmGbovcFWv5Uj14hOyC+n0l45N7owMg=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Controls.DataGrid";
-    version = "11.2.5";
-    hash = "sha256-eGKc+UnsO5nNiUd7+n3CQW6vIWq2qpazYvYXrVTQY7s=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Desktop";
-    version = "11.2.5";
-    hash = "sha256-rDJ1NJM3tEqB7sRszj0AfplwkkvtE3Hvn7acrIsq+yw=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Diagnostics";
-    version = "11.2.5";
-    hash = "sha256-WsAMBmNfUKMB2II3AfM8A0klfJR/vgEtRUTGpgC6F3A=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.FreeDesktop";
-    version = "11.2.5";
-    hash = "sha256-rLzsxUQS1LLLcLWkDR8SLLwLY53vUMqgiKoDWM6PjtM=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Native";
-    version = "11.2.5";
-    hash = "sha256-XQQgcfbRRHPzH432M1KzkSEtLQof40yCt+KIrQREBY0=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Remote.Protocol";
-    version = "11.2.5";
-    hash = "sha256-Mpml6U6Fl8FUvENGQxpxuw0+pOPvoWbZXV4V1bLUS9w=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Skia";
-    version = "11.2.5";
-    hash = "sha256-su1K1RmQ+syE6ufjrzpQR1yiUa6GEtY5QPlW0GOVKnU=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Themes.Simple";
-    version = "11.2.5";
-    hash = "sha256-EjQ2XA81SS91h8oGUwVxLYewm3Lp5Sa2Lmbj0c8y8BU=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.Win32";
-    version = "11.2.5";
-    hash = "sha256-ljgJgXDxmHOUQ+p8z62mtaK4FTmYAI+c+6gL2lczD/8=";
-  })
-  (fetchNuGet {
-    pname = "Avalonia.X11";
-    version = "11.2.5";
-    hash = "sha256-wHEHcEvOUyIBgBtQZOIs330KajSv8DSEsJP7w4M9i4E=";
-  })
-  (fetchNuGet {
-    pname = "Cogwheel";
-    version = "2.1.0";
-    hash = "sha256-Gby3JWUOSgQQmTLZfiItGdjE95GoZ/Cfqfp1CsWyS5g=";
-  })
-  (fetchNuGet {
-    pname = "CommunityToolkit.Mvvm";
-    version = "8.4.0";
-    hash = "sha256-a0D550q+ffreU9Z+kQPdzJYPNaj1UjgyPofLzUg02ZI=";
-  })
-  (fetchNuGet {
-    pname = "CSharpier.MsBuild";
-    version = "0.30.6";
-    hash = "sha256-FhXf9ggWmWzGp6vz6vJP+ly4SOeyluP6Ic3MfCz1uUA=";
-  })
-  (fetchNuGet {
-    pname = "Deorcify";
-    version = "1.1.0";
-    hash = "sha256-R3V/9z/dP0LyhMNh+SiHD5j+XGr/DxPo4qwaKB+Fbak=";
-  })
-  (fetchNuGet {
-    pname = "DialogHost.Avalonia";
-    version = "0.9.2";
-    hash = "sha256-mDF1CM06p16xtxYg7wo8oJMF0QgMsPPAeQL2d22dhyc=";
-  })
-  (fetchNuGet {
-    pname = "Gress";
-    version = "2.1.1";
-    hash = "sha256-k5EbB4xOWoTCurtIuIx7t3obpWQKQCb7gEZQD6kLf+s=";
-  })
-  (fetchNuGet {
-    pname = "HarfBuzzSharp";
-    version = "7.3.0.3";
-    hash = "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM=";
-  })
-  (fetchNuGet {
-    pname = "HarfBuzzSharp.NativeAssets.Linux";
-    version = "7.3.0.3";
-    hash = "sha256-HW5r16wdlgDMbE/IfE5AQGDVFJ6TS6oipldfMztx+LM=";
-  })
-  (fetchNuGet {
-    pname = "HarfBuzzSharp.NativeAssets.macOS";
-    version = "7.3.0.3";
-    hash = "sha256-UpAVfRIYY8Wh8xD4wFjrXHiJcvlBLuc2Xdm15RwQ76w=";
-  })
-  (fetchNuGet {
-    pname = "HarfBuzzSharp.NativeAssets.WebAssembly";
-    version = "7.3.0.3";
-    hash = "sha256-jHrU70rOADAcsVfVfozU33t/5B5Tk0CurRTf4fVQe3I=";
-  })
-  (fetchNuGet {
-    pname = "HarfBuzzSharp.NativeAssets.Win32";
-    version = "7.3.0.3";
-    hash = "sha256-v/PeEfleJcx9tsEQAo5+7Q0XPNgBqiSLNnB2nnAGp+I=";
-  })
-  (fetchNuGet {
-    pname = "JsonExtensions";
-    version = "1.2.0";
-    hash = "sha256-vhuDDUSzDS5u9dfup0qk6j7Vc9i8Wyo7dBivpVaEpDw=";
-  })
-  (fetchNuGet {
-    pname = "Material.Avalonia";
-    version = "3.9.2";
-    hash = "sha256-CZRVo/i3qUE5Qj7H2yCrtV8ThDOfjMWTyGHLm0/Bajw=";
-  })
-  (fetchNuGet {
-    pname = "Material.Icons";
-    version = "2.2.0";
-    hash = "sha256-Gw2a7oXicf3yQKEgRdwBJ0DubMvf8iEkn6GtcLF9zJM=";
-  })
-  (fetchNuGet {
-    pname = "Material.Icons.Avalonia";
-    version = "2.2.0";
-    hash = "sha256-RkYaULaVMjm2HJV23gGRHomv6jI0dE/lIk1AWwkWJKA=";
-  })
-  (fetchNuGet {
-    pname = "MicroCom.Runtime";
-    version = "0.11.0";
-    hash = "sha256-VdwpP5fsclvNqJuppaOvwEwv2ofnAI5ZSz2V+UEdLF0=";
-  })
-  (fetchNuGet {
-    pname = "Microsoft.Extensions.DependencyInjection";
-    version = "9.0.2";
-    hash = "sha256-jNQVj2Xo7wzVdNDu27bLbYCVUOF8yDVrFtC3cZ9OsXo=";
-  })
-  (fetchNuGet {
-    pname = "Microsoft.Extensions.DependencyInjection.Abstractions";
-    version = "9.0.2";
-    hash = "sha256-WoTLgw/OlXhgN54Szip0Zpne7i/YTXwZ1ZLCPcHV6QM=";
-  })
-  (fetchNuGet {
-    pname = "Onova";
-    version = "2.6.12";
-    hash = "sha256-kYChxhtYxRhQ5gldSKg+jr6SoMqq6w2ezXZkBd4AtZk=";
-  })
-  (fetchNuGet {
-    pname = "Polly";
-    version = "8.5.2";
-    hash = "sha256-IrN06ddOIJ0VYuVefe3LvfW0kX20ATRQkEBg9CBomRA=";
-  })
-  (fetchNuGet {
-    pname = "Polly.Core";
-    version = "8.5.2";
-    hash = "sha256-PAwsWqrCieCf/7Y87fV7XMKoaY2abCQNtI+4oyyMifk=";
-  })
-  (fetchNuGet {
-    pname = "RazorBlade";
-    version = "0.8.0";
-    hash = "sha256-ARj2CczrO3oxPgNcx2OAzfCppi1TE9ZDhPBnrCkKM6M=";
-  })
-  (fetchNuGet {
-    pname = "SkiaSharp";
-    version = "2.88.9";
-    hash = "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24=";
-  })
-  (fetchNuGet {
-    pname = "SkiaSharp.NativeAssets.Linux";
-    version = "2.88.9";
-    hash = "sha256-mQ/oBaqRR71WfS66mJCvcc3uKW7CNEHoPN2JilDbw/A=";
-  })
-  (fetchNuGet {
-    pname = "SkiaSharp.NativeAssets.macOS";
-    version = "2.88.9";
-    hash = "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g=";
-  })
-  (fetchNuGet {
-    pname = "SkiaSharp.NativeAssets.WebAssembly";
-    version = "2.88.9";
-    hash = "sha256-vgFL4Pdy3O1RKBp+T9N3W4nkH9yurZ0suo8u3gPmmhY=";
-  })
-  (fetchNuGet {
-    pname = "SkiaSharp.NativeAssets.Win32";
-    version = "2.88.9";
-    hash = "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4=";
-  })
-  (fetchNuGet {
-    pname = "Superpower";
-    version = "3.0.0";
-    hash = "sha256-5MNmhBDYyOs+sTH364Qdn+Ck328BAQaVC1KMQ7yK2Vw=";
-  })
-  (fetchNuGet {
-    pname = "System.IO.Pipelines";
-    version = "8.0.0";
-    hash = "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE=";
-  })
-  (fetchNuGet {
-    pname = "Tmds.DBus.Protocol";
-    version = "0.20.0";
-    hash = "sha256-CRW/tkgsuBiBJfRwou12ozRQsWhHDooeP88E5wWpWJw=";
-  })
-  (fetchNuGet {
-    pname = "WebMarkupMin.Core";
-    version = "2.17.0";
-    hash = "sha256-LuTotFyrjbUf9hrVqNPVs443lizPgNINbKoHT4cfjYs=";
-  })
-  (fetchNuGet {
-    pname = "YoutubeExplode";
-    version = "6.5.3";
-    hash = "sha256-fxmplhCjy9AMBs8uwH08OBBfo450l6qiTNdmvVqLDB8=";
-  })
-]
diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
index e15363b51eb7..189246e0029a 100644
--- a/pkgs/by-name/di/discordchatexporter-desktop/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
@@ -9,19 +9,19 @@
 
 buildDotnetModule rec {
   pname = "discordchatexporter-desktop";
-  version = "2.44.2";
+  version = "2.46";
 
   src = fetchFromGitHub {
     owner = "tyrrrz";
     repo = "discordchatexporter";
     rev = version;
-    hash = "sha256-Dc6OSWUTFftP2tyRFoxHm+TsnSMDfx627DhmYnPie9w=";
+    hash = "sha256-Ns0lZQ0ZKbwd9v+h09DvC7cvw/1VkPo/VglND9pLocg=";
   };
 
   env.XDG_CONFIG_HOME = "$HOME/.config";
 
   projectFile = "DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj";
-  nugetDeps = ./deps.nix;
+  nugetDeps = ./deps.json;
   dotnet-sdk = dotnetCorePackages.sdk_9_0;
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
