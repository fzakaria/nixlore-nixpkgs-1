From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Sun, 21 Jul 2024 13:55:50 +0000
Message-ID: <308854.r2190336131@nixpkgs.nixlore.dev>
In-Reply-To: <308854@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#pullrequestreview-2190336131
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build this locally without manual intervention:
```
trying https://file2-cdn.creality.com/file/05a4538e0c7222ce547eb8d58ef0251e/Creality_Print-v4.3.7.6627-x86_64-Release.AppImage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (7) Failed to connect to file2-cdn.creality.com port 443 after 234 ms: Couldn't connect to server
error: cannot download Creality_Print-v4.3.7.6627-x86_64-Release.AppImage from any mirror
```

I had to download the [appimage](https://file2-cdn.creality.com/file/05a4538e0c7222ce547eb8d58ef0251e/Creality_Print-v4.3.7.6627-x86_64-Release.AppImage) manually by visiting their website first and then `nix store prefetch-file` it.

By the way, is there a reason we're not building this from source?
