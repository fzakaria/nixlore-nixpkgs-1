From: "sergei1152" <sergei1152@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Wed, 02 Apr 2025 06:43:56 +0000
Message-ID: <395096.c2771487074@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2771487074
X-GitHub-Login: sergei1152
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't build the APK on flutter 3.2.9. Maybe this is a different issue, but seems like something in flutter is trying to read something from its sdk path, which can't happen since nix is read only? Just a guess though. 

Using flutter 3.2.4 seems to work (using flutter324 package).

```
Execution failed for task ':18b71d647a:compileKotlin'.
[        ] > java.nio.file.NoSuchFileException: /nix/store/8vnzihpqgg3ccl0zbvav0fmmzwij8pdc-flutter-wrapped-3.29.2-sdk-links/packages/flutter_tools/gradle/.gradle/kotlin/sessions/kotlin-compiler-18069360964799590179.salive
```

[flutter329kotlin.log](https://github.com/user-attachments/files/19562510/flutter329kotlin.log)
