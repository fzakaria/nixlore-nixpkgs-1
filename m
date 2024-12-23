From: "xaiyadev" <xaiyadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules/firefly-iii: dormant cache prevents updating
Date: Mon, 23 Dec 2024 07:26:30 +0000
Message-ID: <346864.c2559064596@nixpkgs.nixlore.dev>
In-Reply-To: <346864@nixpkgs.nixlore.dev>
References: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864#issuecomment-2559064596
X-GitHub-Login: xaiyadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savyajha sorry for the late answer, was busy and had no access to my laptop

Here is the output with the same error again on my server:
![image](https://github.com/user-attachments/assets/adc26bdc-1d60-484f-8647-93928eb7c5ed)

As I already mentioned, the systemctl error dissapears if I remove the dataDir folder.
This time only the folder ``storage/framework`` was created, without files or anything else
