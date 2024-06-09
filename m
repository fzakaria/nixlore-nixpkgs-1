From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Sun, 09 Jun 2024 11:36:36 +0000
Message-ID: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. We need to keep code name simple and universal, not every culture know how to type ñ on their keyboard
2. Avoid unnecessary and potential trouble caused by unicode 
https://github.com/NixOS/nixpkgs/issues/315574  
3. According to wiki, vicuña is same as vicuna

>  The vicuña or vicuna is one of the two wild South American camelids, which live in the high alpine areas of the Andes, the other being the guanaco, which lives at lower elevations. [Wikipedia](https://en.wikipedia.org/wiki/Vicu%C3%B1a)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/318511
base-commit: 89e91c7717cce557872d26c9d937d13d84753094
