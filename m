From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.qiskit-terra: fix cargo deps hash
Date: Wed, 22 Nov 2023 14:59:34 +0000
Message-ID: <269188.c1822932455@nixpkgs.nixlore.dev>
In-Reply-To: <269188@nixpkgs.nixlore.dev>
References: <269188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269188#issuecomment-1822932455
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests completed after 46 minutes. @drewrisinger do you still care about qiskit in nixpkgs?
```
qiskit-terra> FAILED test/python/circuit/test_parameters.py::TestParameterExpressions::test_complex_parameter_bound_to_real - qiskit.circuit.exceptions.CircuitError: "Invalid param type <class 'complex...
qiskit-terra> FAILED test/python/circuit/test_parameters.py::TestParameterExpressions::test_expressions_of_parameter_with_constant - AssertionError: (1.408343819019456e-16+2.3j) != 2.3j
qiskit-terra> FAILED test/python/primitives/test_backend_estimator.py::TestBackendEstimator::test_bound_pass_manager - AssertionError: 0 != 2
qiskit-terra> FAILED test/python/primitives/test_backend_sampler.py::TestBackendSampler::test_bound_pass_manager - AssertionError: 0 != 2
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_6095 - AssertionError: 0.9994374927033252 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_alternative_colors - AssertionError: 0.9995340771892295 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_barrier_label - AssertionError: 0.999046559669474 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_big_gates - AssertionError: 0.9976004424462999 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_bit_conditional_with_cregbundle - AssertionError: 0.9975495633584092 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_bw - AssertionError: 0.9996773543053035 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_calibrations - AssertionError: 0.999767870131076 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_calibrations_with_control_gates - AssertionError: 0.9983131896191523 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_calibrations_with_rzz_and_rxx - AssertionError: 0.9980991468850211 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_calibrations_with_swap_and_reset - AssertionError: 0.9989448903417824 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_cnot - AssertionError: 0.999777183600713 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_conditional - AssertionError: 0.9992739446987879 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_conditional_gates_right_of_measures_with_bits - AssertionError: 0.999692392875819 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_conditions_measures_with_bits - AssertionError: 0.9997890859706161 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_conditions_with_bits_reverse - AssertionError: 0.9988371336875486 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_creg_initial - AssertionError: 0.9989719118559901 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_cswap_rzz - AssertionError: 0.9986368571632364 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_ctrl_labels - AssertionError: 0.9945965881023434 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_cz - AssertionError: 0.9987988658586925 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_figwidth - AssertionError: 0.9995465342258691 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_fold_4 - AssertionError: 0.9998495788206979 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_fold_minus1 - AssertionError: 0.999884235055119 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_fold_with_conditions - AssertionError: 0.9663832520369023 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_for_loop_op - AssertionError: 0.9996758305400945 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_ghz_to_gate - AssertionError: 0.9975189618455147 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_idle_wires_barrier - AssertionError: 0.9992740817627003 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_else_op - AssertionError: 0.9994871507963149 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_else_op_fold - AssertionError: 0.9996876569370782 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_else_op_nested - AssertionError: 0.9997431400683778 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_else_op_textbook_style - AssertionError: 0.9994871507963149 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_else_op_wire_order - AssertionError: 0.9997431400683778 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_else_with_body - AssertionError: 0.9995281025496549 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_if_op - AssertionError: 0.9992859775198084 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_init_reset - AssertionError: 0.9984021817330054 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_instruction_1q_1c - AssertionError: 0.9995421028531729 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_instruction_3q_3c_circ1 - AssertionError: 0.9980062215496223 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_instruction_3q_3c_circ2 - AssertionError: 0.9980062215496223 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_instruction_3q_3c_circ3 - AssertionError: 0.9982069000212009 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_long_name - AssertionError: 0.9956313854827863 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_meas_condition - AssertionError: 0.9992365779755705 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_measures_with_conditions - AssertionError: 0.9977811428691611 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_multi_underscore_reg_names - AssertionError: 0.997063053454851 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_no_barriers_false - AssertionError: 0.9996943185411616 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_no_ops - AssertionError: 0.9996249741361474 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_one_bit_regs - AssertionError: 0.9997739743110113 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_overwide_gates - AssertionError: 0.9985308097830784 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_partial_layout - AssertionError: 0.9977666658932176 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_pauli_clifford - AssertionError: 0.9996530372584606 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_pi_param_expr - AssertionError: 0.9985383244206774 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_plot_barriers - AssertionError: 0.999853780529617 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_plot_partial_barrier - AssertionError: 0.999823131907004 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_r_gates - AssertionError: 0.9978132317339365 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_registerless_one_bit - AssertionError: 0.9998620689655172 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_reverse_bits - AssertionError: 0.9996889561123173 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_reverse_bits_condition - AssertionError: 0.9991785018100807 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_scale - AssertionError: 0.9985310485205202 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_sidetext_with_condition - AssertionError: 0.9988529171293641 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_style_custom_gates - AssertionError: 0.9979747530657604 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_subfont_change - AssertionError: 0.9996279671147325 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_switch_case_op - AssertionError: 0.9994816535466942 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_user_ax_subplot - AssertionError: 0.9997418501862538 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_user_style - AssertionError: 0.9995563604540925 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_while_loop_op - AssertionError: 0.9997317475377248 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_wire_order - AssertionError: 0.999119871460297 not greater than or equal to 0.9999
qiskit-terra> FAILED test/visual/mpl/circuit/test_circuit_matplotlib_drawer.py::TestCircuitMatplotlibDrawer::test_with_global_phase - AssertionError: 0.9983295597484276 not greater than or equal to 0.9999
qiskit-terra> = 69 failed, 20912 passed, 311 skipped, 433 deselected, 5 xfailed, 1388 warnings in 2774.30s (0:46:14) =
