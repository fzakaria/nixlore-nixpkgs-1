From: "Saeverix" <Saeverix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Wed, 15 Jan 2025 12:26:02 +0000
Message-ID: <374021.c2592673422@nixpkgs.nixlore.dev>
In-Reply-To: <374021@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#issuecomment-2592673422
X-GitHub-Login: Saeverix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyawox thank you for the tips. I see that this is not a simple update then. ~~Currently the update is even impossible, since `electron_33` isn't even available yet on NixOS. Guess I will have to put this one in the fridge for now.~~

Looks like it does build fine with `electron_33` and `oo7`. The app functions like expected and I was able to login and use my passwords just fine.
![image](https://github.com/user-attachments/assets/86ad8549-818d-4194-8e5a-863f561bd122)

As for the other two issues you mentions, I guess that might be something for a separate pull request.
