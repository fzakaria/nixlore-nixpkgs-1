From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsis: 3.06.1 -> 3.11
Date: Fri, 01 Nov 2024 04:33:19 +0000
Message-ID: <349866.c2451276997@nixpkgs.nixlore.dev>
In-Reply-To: <349866@nixpkgs.nixlore.dev>
References: <349866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349866#issuecomment-2451276997
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/a48792c8-0353-4c25-b064-32531eef4659)

This is a build failure. Click on Details:

![image](https://github.com/user-attachments/assets/441cb15f-d390-4d7e-bfa1-ab77a660e30d)

If you want to see the full log, click on "View more details on OfBorg".

This is failed because the hash of the downloaded source is different from the hash you gave. This may be caused by many reasons, such as the upstream moved the tag. You should regenerate the hash locally, see if it has changed, and force push to this commit.
