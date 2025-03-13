From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlir: missing `libMLIR.so`
Date: Thu, 13 Mar 2025 04:27:47 +0000
Message-ID: <389430.c2719890561@nixpkgs.nixlore.dev>
In-Reply-To: <389430@nixpkgs.nixlore.dev>
References: <389430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389430#issuecomment-2719890561
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAffineAnalysis.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAffineDialect.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAffineToStandard.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAffineTransformOps.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAffineTransforms.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAffineUtils.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMDGPUDialect.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMDGPUToROCDL.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMDGPUTransforms.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMDGPUUtils.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMXDialect.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMXToLLVMIRTranslation.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAMXTransforms.a
/nix/store/4pww2wqpaby9w48gv3s84c5zqcbx3ncz-mlir-19.1.7/lib/libMLIRAnalysis.a
```
We've got a bunch of `libMLIR` components. Does `libMLIR.so` exist when you build upstream LLVM?
