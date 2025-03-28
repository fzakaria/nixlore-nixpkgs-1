From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking bug for code-cursor 0.45.14 -> current
Date: Fri, 28 Mar 2025 06:00:49 +0000
Message-ID: <392555.c2760296536@nixpkgs.nixlore.dev>
In-Reply-To: <392555@nixpkgs.nixlore.dev>
References: <392555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392555#issuecomment-2760296536
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing it! 

> The app does not launch as it usually did from rofi (menu launcher) 

Cursor's packaging changed extensively from 0.45.x to now, so I can't be sure if it's their code or mine. Can you check in the Cursor forum to see if anybody else is having that problem on other Linux installations?

Also feel free to open a bug report. I can add it to the list of things to fix after this PR.

and when I launch it from terminal it shows this warning:
> 
> ![Image](https://github.com/user-attachments/assets/eeee38cb-d022-42f0-b6e2-f1e0d50c7d40)

We've had that warning from the start. Nobody has said it impairs using the app, just that it adds noise to the console. I haven't been able to solve it yet and will ask for help from Cursor.
