From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 31 Dec 2024 18:19:41 +0000
Message-ID: <369574.c2566641004@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-2566641004
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver

> * The service should be started by default with the `ui.enable` option set to true, but allow to be disabled.

That will break this setting in the app (it just won't have any effect), not sure whether we want to do it by default
![image](https://github.com/user-attachments/assets/600cb055-2d85-4a70-a01c-1375eedd2023)

> * Maybe allow for the notification to be disabled. Not sure why people would do that, but you never know.

You can disable it in-app
![image](https://github.com/user-attachments/assets/a2874b7c-a168-4394-a3c7-d7b25495d855)
