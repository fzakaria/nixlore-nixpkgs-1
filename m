From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euphonica: init at 0.94.1-alpha
Date: Sat, 28 Jun 2025 08:18:16 +0000
Message-ID: <420363.c3015095445@nixpkgs.nixlore.dev>
In-Reply-To: <420363@nixpkgs.nixlore.dev>
References: <420363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420363#issuecomment-3015095445
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
thread '<unnamed>' panicked at src/cache/controller.rs:211:50:
Unable to store placeholder album meta: InsufficientKey
Cannot download album art: no local album meta could be found for a8228f3c7460458d8a6b9967a46d733c_01.mp3
No album meta could be found for a8228f3c7460458d8a6b9967a46d733c_01.mp3. Pushing empty document...
```
When the album cover is empty. This should be a bug, please submit it upstream
