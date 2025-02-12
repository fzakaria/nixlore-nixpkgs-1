From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri-qt6.lomiri-weather-app: init at 6.2.0-unstable-2026-03-21
Date: Wed, 12 Feb 2025 17:45:12 +0000
Message-ID: <381300.c2654437449@nixpkgs.nixlore.dev>
In-Reply-To: <381300@nixpkgs.nixlore.dev>
References: <381300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381300#issuecomment-2654437449
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be an issue with flatbuffer data verification, disabling the erroring-out on verification failure makes the app work properly under Lomiri: https://gitlab.com/ubports/development/apps/lomiri-weather-app/-/issues/118

![image](https://github.com/user-attachments/assets/00c55393-78c8-46ef-8b8e-b0324752657e)
![image](https://github.com/user-attachments/assets/bf7cc673-4f53-4031-9559-058c31f5e531)
![image](https://github.com/user-attachments/assets/83bc52e5-5ca4-41cd-9abb-0b194916c954)
